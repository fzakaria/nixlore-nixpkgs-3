From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:24:40 +0000
Message-ID: <48378.r164487924@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#pullrequestreview-164487924
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Move the main code flow into `main()` and add
```py
if __name__ == "__main__": 
    main()
```

`import` statements should all be at the top. Please also add docstrings.
