From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink all programs that do not need wrapping
Date: Thu, 28 Dec 2017 14:27:31 +0000
Message-ID: <33110.c354296672@nixpkgs.nixlore.dev>
In-Reply-To: <33110@nixpkgs.nixlore.dev>
References: <33110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33110#issuecomment-354296672
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the

```
addToSearchPath _PATH @bintools_bin@/bin
```

In bintools-wrapper's setup hook should be doing that.
