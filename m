From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jpegexiforient: init at 2002-02-17
Date: Thu, 14 Nov 2019 01:29:10 +0000
Message-ID: <73361.r316664539@nixpkgs.nixlore.dev>
In-Reply-To: <73361@nixpkgs.nixlore.dev>
References: <73361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73361#pullrequestreview-316664539
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would break this out into two commits:

```
jpegexiforient: init at unstable-2002-02-17
feh: add jpegexiforient to wrapped path
```

I could see an instance where someone may want to revert the wrapping, and currently they would also have to remove the jpegexiforient package as well
