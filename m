From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Is sl unfree or too free ? (licensing issue)
Date: Tue, 24 Jun 2014 14:41:48 +0000
Message-ID: <3072.c46979767@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072#issuecomment-46979767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should consider coding such licenses in-place like

```
meta.license = {
  name = "free-other";
  url = https://github.com/mtoyoda/sl/blob/master/LICENSE;
};
```
