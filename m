From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sun, 09 Jul 2017 16:09:34 +0000
Message-ID: <27234.c313929138@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313929138
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to work if I feed it a regex:

```
$  nix-env -qa  .\*idea.\*
idea-community-14.1.7
idea-community-2017.1.3
idea-ultimate-14.1.7
idea-ultimate-15.0.6
idea-ultimate-2017.1.4
```

**EDIT**: lack of which (regex, that is) I totally overlooked in your initial report... apologies for that.
