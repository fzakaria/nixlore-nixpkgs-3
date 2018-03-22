From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update systemd and unbreak staging
Date: Thu, 22 Mar 2018 19:30:55 +0000
Message-ID: <37647.c375430089@nixpkgs.nixlore.dev>
In-Reply-To: <37647@nixpkgs.nixlore.dev>
References: <37647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37647#issuecomment-375430089
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in systemd: removed https://github.com/NixOS/systemd/commit/0a69f1d44b385c3187b9aa81d264a11a79b551d0 along with https://github.com/NixOS/systemd/commit/74e8210b48905cb1b69e4d97a1cfc530ab423fdb , added a patch on top to fix build with new `libgpg-error`.

https://github.com/abbradar/systemd/tree/nixos-v238 this should be pushed to a new branch in NixOS/systemd.

cc @fpletz
