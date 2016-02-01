From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97
Date: Mon, 01 Feb 2016 19:19:51 +0000
Message-ID: <12717.c178139138@nixpkgs.nixlore.dev>
In-Reply-To: <12717@nixpkgs.nixlore.dev>
References: <12717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12717#issuecomment-178139138
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
BTW a nitpick: these commits are apparently done with an e-mail address that isn't registered with your github account, so this commit isn't recognized as yours.
```

For reasons of spam. I am fairly sure that spam bots are trawling github. So I protected my email and make my commits using my spam inbox.

```
Where did you get the bin hashes for dev version? The URLs in nixpkgs are still unable to download them.
```

I just used update.sh which did download them.

```
We should add some that can, or do something else about it.
```

Agreed.

The update.sh script, while well intentioned is not fit for purpose and needs to go.
It has created an issue which in reality does not exist.
