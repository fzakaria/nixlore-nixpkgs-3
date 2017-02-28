From: "pietervdvn" <pietervdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Tue, 28 Feb 2017 19:54:30 +0000
Message-ID: <14874.c283144402@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-283144402
X-GitHub-Login: pietervdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brand new user here, can't do anything with nix for now...

Stack build for 'rasa' (the haskell editor, which uses nix)
(Sorry for the humongous output pasted here, but github didn't want it as .txt :cry:  )

	 rasa $ stack build
	download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/g6farv9l1zvvazv2kwj9hxjpk2kyi8rs.narinfo’ after 5 seconds...
	download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/fv4gbvd4alfjahwaiyrsxi3pb74ppx5q.narinfo’ after 5 seconds...
	download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/afxsz93q2i1wzi66si26z7mm2ff2ykpg.narinfo’ after 5 seconds...
	…
