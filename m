From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Tue, 08 Mar 2016 17:43:51 +0000
Message-ID: <9644.c193885007@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-193885007
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice ! Now, we only have to bisect qt v4.8.6 to v4.8.7 :grinning:

Fear not:

```
qt$ git log v4.8.6..v4.8.7 --pretty=oneline | wc -l   
164
```
