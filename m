From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Thu, 14 Jun 2018 13:42:19 +0000
Message-ID: <41858.c397300244@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-397300244
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only real good way I can think of doing this while remaining declarative is to look at the diff of the previous revision and the current revision and applying it to all the files in the home directory, that way it'd update files as needed to comply with the central declarative configuration file. I don't know of a good way to go about this however.
