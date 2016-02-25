From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update rust pkg
Date: Thu, 25 Feb 2016 10:10:36 +0000
Message-ID: <13442.c188704094@nixpkgs.nixlore.dev>
In-Reply-To: <13442@nixpkgs.nixlore.dev>
References: <13442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13442#issuecomment-188704094
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I make `deepSha256 = ""`
I'm getting error

```
Caused by:
  Couldn't resolve host name
```

instead of 

```
Caused by:
  Problem with the SSL CA cert (path? access rights?)
```
