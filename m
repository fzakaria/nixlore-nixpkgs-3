From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: 1.3.2 -> 1.4.3
Date: Mon, 19 Sep 2016 15:18:56 +0000
Message-ID: <18705.c248023831@nixpkgs.nixlore.dev>
In-Reply-To: <18705@nixpkgs.nixlore.dev>
References: <18705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18705#issuecomment-248023831
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to create a new entry without anything in `PATH`, I get the following errors: 

```
% PATH= result/bin/rofi-pass
/nix/store/lc90l9bvm7k06df9ir0nmkxp288b5lpp-rofi-pass-1.4.3/bin/.rofi-pass-wrapped: line 469: xclip: command not found
/nix/store/lc90l9bvm7k06df9ir0nmkxp288b5lpp-rofi-pass-1.4.3/bin/.rofi-pass-wrapped: line 465: sed: command not found
```

Can you add them to `wrapperPath`?

The other things looks good to me.
