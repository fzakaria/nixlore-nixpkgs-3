From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Wed, 24 Feb 2016 13:48:51 +0000
Message-ID: <13363.c188262786@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188262786
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Substitute `<PATCH1>` for `9525ab....`, `<PATCH2>` for `b641927...` -- there are only two needed (I was mistaken) so the final command would look like:
```
git cherry-pick 9525abdeec4129de158369d323c673fa19c5fa64 b64192744a985a5214fb249565bef0841936d4ae
```
