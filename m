From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow choosing gtk2 or gtk3
Date: Tue, 14 Apr 2015 15:06:33 +0000
Message-ID: <7294.c92894829@nixpkgs.nixlore.dev>
In-Reply-To: <7294@nixpkgs.nixlore.dev>
References: <7294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7294#issuecomment-92894829
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be much easier to accept an argument `gtk` and to override that to either version 2 or 3 depending on the preference? The whole `withGTK` argument thing seems redundant to me.
