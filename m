From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-guestadditions: fix xorg incompatibility
Date: Sun, 23 Jun 2013 12:19:23 +0000
Message-ID: <671.c19873083@nixpkgs.nixlore.dev>
In-Reply-To: <671@nixpkgs.nixlore.dev>
References: <671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/671#issuecomment-19873083
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Now I've integrated your commit.

And thanks for showing me this cool trick (append .patch to github urls):
curl https://github.com/vcunat/nixpkgs/commit/eb0a85d16010115126b71df37b177448e09d0952.patch | git am
