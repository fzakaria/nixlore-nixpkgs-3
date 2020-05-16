From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.2.6 -> 0.4.3.5
Date: Sat, 16 May 2020 10:58:07 +0000
Message-ID: <86267.c629627738@nixpkgs.nixlore.dev>
In-Reply-To: <86267@nixpkgs.nixlore.dev>
References: <86267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86267#issuecomment-629627738
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @joachifm can you please take a look. I've tried running your script but it doesn't work.

```
/nix/store/m55g51x0miw51qa5wwk5z99068fsh4qs-update-tor
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13477    0 13477    0     0  66717      0 --:--:-- --:--:-- --:--:-- 66717
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7558k  100 7558k    0     0  9263k      0 --:--:-- --:--:-- --:--:-- 9251k
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   833  100   833    0     0   1232      0 --:--:-- --:--:-- --:--:--  1230
gpg: keybox '/home/cole/code/nixpkgs/tor/pkgs/tools/security/tor/gnupg/pubring.kbx' created
gpg: key EB5A896A28988BF5: new key but contains no user ID - skipped
gpg: key FE43009C4607B1FB: new key but contains no user ID - skipped
gpg: key C218525819F78451: new key but contains no user ID - skipped
gpg: key EB5A896A28988BF5: new key but contains no user ID - skipped
gpg: Total number processed: 4
gpg:           w/o user IDs: 4
gpg: Signature made Fri 15 May 2020 05:26:55 AM PDT
gpg:                using RSA key 7A02B3521DC75C542BA015456AFEE6D49E92B601
gpg: Can't check signature: No public key
```

and the derivation isn't updated.
