From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 7.7 -> 9.1.2
Date: Sun, 19 Aug 2018 22:54:42 +0000
Message-ID: <44951.c414161857@nixpkgs.nixlore.dev>
In-Reply-To: <44951@nixpkgs.nixlore.dev>
References: <44951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44951#issuecomment-414161857
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting that fatal startup error:

```terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid
Aborted
```

Wasn't that fixed? I'm on NixOS 18.03.
