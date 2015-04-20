From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs-24: Removed obsolete patch file
Date: Mon, 20 Apr 2015 05:56:43 +0000
Message-ID: <7473.c94364473@nixpkgs.nixlore.dev>
In-Reply-To: <7473@nixpkgs.nixlore.dev>
References: <7473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7473#issuecomment-94364473
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will break nixpkgs eval. You need to delete all references to the patch (in nixpkgs) before removing it.
