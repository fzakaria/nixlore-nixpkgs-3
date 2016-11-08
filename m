From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: startup failure when running under KDM
Date: Tue, 08 Nov 2016 02:40:31 +0000
Message-ID: <20157.c259029326@nixpkgs.nixlore.dev>
In-Reply-To: <20157@nixpkgs.nixlore.dev>
References: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157#issuecomment-259029326
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a diff of the `nix-store -qR ..` of both vms. http://hastebin.com/miwazehera.diff
There isn't much to go on. Those etc dirs are equal, content-wise.
Strange thing is: the official version works in an FHSUserEnv
