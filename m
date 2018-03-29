From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.6.13 -> 2.7.6
Date: Thu, 29 Mar 2018 16:12:35 +0000
Message-ID: <35224.c377287576@nixpkgs.nixlore.dev>
In-Reply-To: <35224@nixpkgs.nixlore.dev>
References: <35224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35224#issuecomment-377287576
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also cherry-picked to the release-17.09 branch

This was a breaking change. Ever since d09e425aea3e09b6cec5c7b05cc0603f6853748b a (fairly boring) app of ours fails with:

```
You have already activated bundler 1.16.1, but your Gemfile requires bundler 1.14.6. Prepending `bundle exec` to your command may solve this. (Gem::LoadError)
```

in a previously-working bundix environment.
