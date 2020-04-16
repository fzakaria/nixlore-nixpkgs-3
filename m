From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Thu, 16 Apr 2020 11:32:09 +0000
Message-ID: <65469.c614596287@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-614596287
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terlar what happens if you run `ipptool -t -v ipp://192.168.123.45/ipp/print ipp-2.0.test |grep FAIL` (and put in the correct IP of your printer)?

I get:

```
    RFC 8011 section 4.2.1: Print-Job Operation                          [FAIL]
    PWG 5100.12 section 6.2 - Required Printer Description Attributes    [FAIL]
```

But no Idea whether that's important
