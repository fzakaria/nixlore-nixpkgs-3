From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK no longer installable due to missing downloads
Date: Wed, 19 Oct 2016 14:52:30 +0000
Message-ID: <19690.c254837138@nixpkgs.nixlore.dev>
In-Reply-To: <19690@nixpkgs.nixlore.dev>
References: <19690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19690#issuecomment-254837138
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

userconfig:

{
  allowUnfree = true;

  firefox = {
    jre = true;
    enableGoogleTalkPlugin = true;
    enableAdobeFlash = true;
  };

  chromium = {
    jre = true;
    enablePepperFlash = true; # Chromium's non-NSAPI alternative to Adobe Flash
    enablePepperPDF = true;
  };
}

```
```
