From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable libtorrent and xmlrpc-c on darwin
Date: Wed, 04 Apr 2018 08:07:07 +0000
Message-ID: <38417.c378516509@nixpkgs.nixlore.dev>
In-Reply-To: <38417@nixpkgs.nixlore.dev>
References: <38417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38417#issuecomment-378516509
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also backported:

git backport eb6a85e03dcb513c48e9ae05d78b2f48d3002c34 88bb01481e2a12505b6c04bd451b3d956e25ffee
[detached HEAD 1a7464ea49c] xmlrpc-c: enable darwin build
 Author: Mario Rodas <marsam@users.noreply.github.com>
 Date: Tue Apr 3 20:30:51 2018 -0500
 1 file changed, 1 insertion(+), 1 deletion(-)
[detached HEAD e8982eb4b13] libtorrent: enable darwin build
 Author: Mario Rodas <marsam@users.noreply.github.com>
 Date: Tue Apr 3 20:31:13 2018 -0500
 1 file changed, 1 insertion(+), 1 deletion(-)
