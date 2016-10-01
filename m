From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlibsetroot: init at 1.2
Date: Sat, 01 Oct 2016 13:33:14 +0000
Message-ID: <17843.c250912749@nixpkgs.nixlore.dev>
In-Reply-To: <17843@nixpkgs.nixlore.dev>
References: <17843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17843#issuecomment-250912749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What command can I use to test the functionality of this package?
The following failed:

```
$ imlibsetroot capybara.jpg
X Error of failed request:  BadMatch (invalid parameter attributes)
  Major opcode of failed request:  2 (X_ChangeWindowAttributes)
  Serial number of failed request:  40
  Current serial number in output stream:  43
```
