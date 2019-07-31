From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipx: init at 1.2
Date: Wed, 31 Jul 2019 18:18:56 +0000
Message-ID: <65055.c516963017@nixpkgs.nixlore.dev>
In-Reply-To: <65055@nixpkgs.nixlore.dev>
References: <65055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65055#issuecomment-516963017
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking on this further... Not including low-impact packages from nixpkgs should be applied more. That leads to the question: How should "low impact" be determined? Lots of options and IMO nothing clear yet. In the meantime, I propose adding a label to PRs that have this feature. Enable quantifying to a degree.

(While I think there are usability issues with using NUR/overlays instead those are separate issues)
