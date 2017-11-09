From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchsvn strips trailing slash from URL
Date: Thu, 09 Nov 2017 14:24:12 +0000
Message-ID: <31441.c343169366@nixpkgs.nixlore.dev>
In-Reply-To: <31441@nixpkgs.nixlore.dev>
References: <31441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31441#issuecomment-343169366
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their SVN server seems unusable anyway:

```
$ svn ls http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2/
Redirecting to URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2': 
Redirecting to URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2':
svn: E195019: Redirect cycle detected for URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2'

$ svn ls http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2
Redirecting to URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2': 
Redirecting to URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2':
svn: E195019: Redirect cycle detected for URL 'http://svn.fkurz.net/ebook2cw/tags/ebook2cw-0.8.2'
```
