From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] shake haskell : disabling tests as it requires gcc, which fails
Date: Wed, 15 Apr 2015 11:14:56 +0000
Message-ID: <7391.c93331696@nixpkgs.nixlore.dev>
In-Reply-To: <7391@nixpkgs.nixlore.dev>
References: <7391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7391#issuecomment-93331696
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this issue seems to be OSX-Only. It builds fine on NixOS. Can you try to modify this patch so it only disables tests on OSX?
