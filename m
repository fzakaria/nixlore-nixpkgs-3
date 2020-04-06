From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant package integration test failure
Date: Mon, 06 Apr 2020 11:27:23 +0000
Message-ID: <82441.c609736569@nixpkgs.nixlore.dev>
In-Reply-To: <82441@nixpkgs.nixlore.dev>
References: <82441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82441#issuecomment-609736569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the research. If we would not need the token, we could just copy the onboarding file from `.storage`:

```
{
    "data": {
        "done": [
            "user",
            "core_config",
            "integration"
        ]
    },
    "key": "onboarding",
    "version": 3
}
```
