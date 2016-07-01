From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 2.0.0 -> 3.0.0
Date: Fri, 01 Jul 2016 10:44:16 +0000
Message-ID: <16623.c229916727@nixpkgs.nixlore.dev>
In-Reply-To: <16623@nixpkgs.nixlore.dev>
References: <16623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16623#issuecomment-229916727
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so hashcat will be Nvidia-only on NixOS when this is merged? I don't have Nvidia GPU (at home), and I guess there are others in my situation, is this enough of a regression to either (1) first make OpenCL work for Intel (and AMD) or (2) keep hashcat 2.0 around (in addition to 3.0)?
