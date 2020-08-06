From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi 3: change governor and dynamic cpu frequence scaling
Date: Thu, 06 Aug 2020 01:22:25 +0000
Message-ID: <43450.c669628030@nixpkgs.nixlore.dev>
In-Reply-To: <43450@nixpkgs.nixlore.dev>
References: <43450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43450#issuecomment-669628030
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue still relevant?  It looks like cpufreq support for raspberry pi was merged into the upstream linux kernel starting with Linux 5.3, in this commit: https://github.com/torvalds/linux/commit/d3df18a97e586702920337056540267807b23f8e
