From: "max-wittig" <max-wittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 12 May 2020 12:01:18 +0000
Message-ID: <86561.c627299204@nixpkgs.nixlore.dev>
In-Reply-To: <86561@nixpkgs.nixlore.dev>
References: <86561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86561#issuecomment-627299204
X-GitHub-Login: max-wittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu I just noticed that, but ran into another problem. Every 2nd deployment or so, the config.toml stays empty: 
![image](https://user-images.githubusercontent.com/6639323/81686817-024fb600-9459-11ea-8bac-8861f9215801.png)

gitlab-runner is happy with an empty config, but I'm not 😄
