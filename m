From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install google-chrome (404).
Date: Mon, 31 Jul 2017 05:05:17 +0000
Message-ID: <25880.c318968653@nixpkgs.nixlore.dev>
In-Reply-To: <25880@nixpkgs.nixlore.dev>
References: <25880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-318968653
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chrome still does not build on `17.03`.

```
curl: (22) The requested URL returned error: 404
error: cannot download google-chrome-stable_58.0.3029.110-1_amd64.deb from any mirror
```

It seems fine on `unstable`, though.
