From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Placeholder for sha256s to avoid length check
Date: Sun, 01 Jul 2018 10:58:18 +0000
Message-ID: <42736.c401599310@nixpkgs.nixlore.dev>
In-Reply-To: <42736@nixpkgs.nixlore.dev>
References: <42736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42736#issuecomment-401599310
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a snippet in Atom (_hides_):

```
'.source.nix':
  'sha256 hash':
    'prefix': 'sha256'
    'body': '''
        sha256 = "${1:0000000000000000000000000000000000000000000000000000}";
      '''
```

An alternate solution would be to make something available that you can plugin as a placeholder, say `lib.emptyhash`
