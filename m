From: "pradeepchhetri" <pradeepchhetri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.9.3 -> 0.10.2
Date: Tue, 31 Jan 2017 06:08:35 +0000
Message-ID: <22239.c276283234@nixpkgs.nixlore.dev>
In-Reply-To: <22239@nixpkgs.nixlore.dev>
References: <22239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22239#issuecomment-276283234
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox @Mic92 I guess the issue is because `simp_le` expects acme version to be between 0.9 and 0.10 (https://github.com/zenhack/simp_le/blob/master/setup.py#L11) I have updated the pull request. Since I very new to nix, do you think  this is the right approach. I would like to get your feedbacks. Thank you.
