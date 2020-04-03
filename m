From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Fri, 03 Apr 2020 21:37:27 +0000
Message-ID: <83630.c608696752@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-608696752
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and [stripped out the stdin support](https://github.com/NixOS/nixpkgs/compare/2c18eabc6314db928ece4bb40e999fc65e57b275..40e20f74828ada96d6ed9484ca6b81ea92ce60e8). Not a huge difference to the patch, but I did it for the conceptual simplification.
