From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: fix directory symlink handling, disable multithreaded fetching
Date: Thu, 20 Jun 2019 16:44:32 +0000
Message-ID: <63580.c504099261@nixpkgs.nixlore.dev>
In-Reply-To: <63580@nixpkgs.nixlore.dev>
References: <63580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63580#issuecomment-504099261
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't cause any changes in existing packages (since if they worked, the symlinks must all have been files and nothing has changed for files).
