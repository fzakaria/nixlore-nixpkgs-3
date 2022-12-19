From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: policykit is effectively broken for programs outside the global environment
Date: Mon, 19 Dec 2022 08:36:48 +0000
Message-ID: <29048.c1357285535@nixpkgs.nixlore.dev>
In-Reply-To: <29048@nixpkgs.nixlore.dev>
References: <29048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29048#issuecomment-1357285535
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though thankfully it wasnt a polkit problem i was having, I just had to run ``xhost +local:`` to get root applications to run.
