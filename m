From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 7.5.3 -> 7.5.4
Date: Wed, 23 Dec 2026 18:54:45 +0000
Message-ID: <606092.c8004877472@nixpkgs.nixlore.dev>
In-Reply-To: <606092@nixpkgs.nixlore.dev>
References: <606092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606092#issuecomment-8004877472
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops there are some tinyasr breaking api changes:
```
64gram-unwrapped> /build/source/Telegram/SourceFiles/speech/speech_native.cpp:153:39: error: too few arguments to function 'tinyasr_session* tinyasr_session_new(const tinyasr_models*, const char*, const char*, double (*)(), uint32_t, int)'
```
