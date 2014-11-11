From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add upstream patch bc151f7 to fix kernel 3.18 builds
Date: Tue, 11 Nov 2014 08:56:42 +0000
Message-ID: <4932.c62518919@nixpkgs.nixlore.dev>
In-Reply-To: <4932@nixpkgs.nixlore.dev>
References: <4932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4932#issuecomment-62518919
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds and seems to run fine but I haven't thoroughly validated that this is safe to run in production. Some preliminary searching leads me to believe that all of the related lock changes were done pre-0.6.3 so this is the only needed patch.
