From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mattermost service
Date: Fri, 29 May 2020 22:52:06 +0000
Message-ID: <17743.c636226382@nixpkgs.nixlore.dev>
In-Reply-To: <17743@nixpkgs.nixlore.dev>
References: <17743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17743#issuecomment-636226382
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I don't quite get how to use it.

With

```
  services.mattermost = {
    enable = true;
  };
```

on 20.03 I get a `Register` button for the first user but after I register, it shows:

![image](https://user-images.githubusercontent.com/399535/83311466-9ec2d800-a20f-11ea-9f9e-da2a6d62ff20.png)

Is there some further config one is expected to make?

**Edit:** Moved to https://github.com/NixOS/nixpkgs/issues/89194#issue-627588131 instead.
