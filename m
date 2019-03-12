From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-raze: init at 0.2.8
Date: Tue, 12 Mar 2019 18:14:39 +0000
Message-ID: <57437.c472120733@nixpkgs.nixlore.dev>
In-Reply-To: <57437@nixpkgs.nixlore.dev>
References: <57437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57437#issuecomment-472120733
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the unexpected error from **cargo-raze on x86_64-darwin** might have been bad timing with a transient issue from [GitHub's troubles earlier today](https://www.githubstatus.com/incidents/tj58y1kx7tqy).

```
unexpected return value from ssl handshake -9808
```
