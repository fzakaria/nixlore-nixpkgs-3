From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Tue, 24 May 2016 22:38:28 +0000
Message-ID: <15384.c221423091@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-221423091
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No, I didn't... but most of our work was orthogonal, so not too much time lost here.
@Shados I made progress about this in https://github.com/fish-shell/fish-shell/issues/3060#issuecomment-221422436. I have tested the proposed patch on nixos and it works very well. I think it is the way to go, instead of growing pam environments.
