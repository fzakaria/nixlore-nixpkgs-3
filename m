From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: openclipart integration is broken
Date: Thu, 27 Dec 2018 19:54:32 +0000
Message-ID: <52963.c450219450@nixpkgs.nixlore.dev>
In-Reply-To: <52963@nixpkgs.nixlore.dev>
References: <52963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52963#issuecomment-450219450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the patch and am getting

```
** (inkscape:11980): WARNING **: 20:52:11.251: ImportDialog::on_xml_file_read():
	Failed to retrieve 'http://openclipart.org/media/feed/rss/hello'
	Operation not supported
```

Probably because the site is down.
