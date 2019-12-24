From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-powerlevel10k: init at unstable-2019-12-19
Date: Tue, 24 Dec 2019 19:43:42 +0000
Message-ID: <76386.c568795688@nixpkgs.nixlore.dev>
In-Reply-To: <76386@nixpkgs.nixlore.dev>
References: <76386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76386#issuecomment-568795688
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to enable this as suggested in the comment, but I get a big fat warning gitstatusd failed to initialize:

```[ERROR]: gitstatus failed to initialize.

  Your git prompt may disappear or become slow.

  Run the following command to retry with extra diagnostics:

    GITSTATUS_LOG_LEVEL=DEBUG gitstatus_start -s 1 -u 1 -d 1 -c 1 -m -1 -a POWERLEVEL9K
```

Unfortunately, when running that command, I don't get any output.
