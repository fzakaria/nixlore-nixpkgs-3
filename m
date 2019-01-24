From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certmgr: Add patch for optional trust of self-signed certificates at remote cfssl apiserver
Date: Thu, 24 Jan 2019 11:14:05 +0000
Message-ID: <45567.c457160471@nixpkgs.nixlore.dev>
In-Reply-To: <45567@nixpkgs.nixlore.dev>
References: <45567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45567#issuecomment-457160471
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the kubernetes refactor merged for 19.03, I've added a separate attribute for the certmgr package with the patch and added a package option to the certmgr service. Also I've rebased on top of current master.
