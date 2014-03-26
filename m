From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdiff: adopt and clean up
Date: Wed, 26 Mar 2014 21:00:57 +0000
Message-ID: <2024.c38739014@nixpkgs.nixlore.dev>
In-Reply-To: <2024@nixpkgs.nixlore.dev>
References: <2024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2024#issuecomment-38739014
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to push this but got confused about the commit message. AFAICS, bsdiff builds OK on hydra for linux but fails for darwin. And what was wrong with the installation step? It places files in $out just fine on my system.

Btw, your commit message says "I'm pretty sure the last game didn't actually properly fix", I think you mean "expression" instead of "game", like you have in your PR cover letter.

Can you please re-read the commit message and ensure it is accurate?
