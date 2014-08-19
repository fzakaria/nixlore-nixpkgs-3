From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc-wrapper: Correctly handle response files.
Date: Tue, 19 Aug 2014 07:11:55 +0000
Message-ID: <3654.c52597890@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654#issuecomment-52597890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't expect to need it on NixOS

```
$ getconf ARG_MAX
2097152
```

except if someone was totally insane to need >2MB :-)
