From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding pygame.patch
Date: Thu, 27 Dec 2012 21:22:13 +0000
Message-ID: <134.c11718806@nixpkgs.nixlore.dev>
In-Reply-To: <134@nixpkgs.nixlore.dev>
References: <134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134#issuecomment-11718806
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what I understood, Marc proposed a change in #133, which was incorrect (10b3a56d8530fcbb7c9657d3f2d5f94eb641ba95). Then Marc fixed it in this pull request, but Peter reverted the merge of #133 in 310c7be3a1822d8e8c27506e9d26ef7b7397e1ab and then this pull request doesn't apply trivially anymore.
