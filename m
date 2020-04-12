From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Sun, 12 Apr 2020 00:38:24 +0000
Message-ID: <85040.c612544058@nixpkgs.nixlore.dev>
In-Reply-To: <85040@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#issuecomment-612544058
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure how to select language for testing, though.

To look up an Esperanto word, enter it as the fist argument to `prevo`:
```bash
prevo malsanulejo
```

To look up a possible Esperanto translation for a non-Esperanto word, pass the two-letter language code as first argument and the word as the second argument:
```bash
prevo en hospital
```
```bash
prevo de Krankenhaus
```
