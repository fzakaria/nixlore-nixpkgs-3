From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add conntrack-tools and missing dependencies.
Date: Sat, 08 Nov 2014 23:15:07 +0000
Message-ID: <4900.c62282816@nixpkgs.nixlore.dev>
In-Reply-To: <4900@nixpkgs.nixlore.dev>
References: <4900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4900#issuecomment-62282816
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, accidentally merged.
Please, can you separate name and version in all your files.
Create smth like 

```
name = "libnetfilter_cthelper-${version}";
version="1.0.0";
```

Please make it and PR again.
