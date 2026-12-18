From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-ui-canonical: 0.23.1.2 -> 0.23.1.3
Date: Fri, 18 Dec 2026 19:59:02 +0000
Message-ID: <604348.c7851810306@nixpkgs.nixlore.dev>
In-Reply-To: <604348@nixpkgs.nixlore.dev>
References: <604348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604348#issuecomment-7851810306
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the new --path paramerter is quite handy for these sort of tests. Previously i used to override `virtualisation.incus.ui.package` in my config and do a rebuild. But now it's really easy to do some manual testing here.
