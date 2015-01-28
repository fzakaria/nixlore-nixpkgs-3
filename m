From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken haskellng pkg
Date: Wed, 28 Jan 2015 22:25:44 +0000
Message-ID: <6038.c71929918@nixpkgs.nixlore.dev>
In-Reply-To: <6038@nixpkgs.nixlore.dev>
References: <6038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6038#issuecomment-71929918
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti just this?

```
lushtags = markBroken super.lushtags;
```
