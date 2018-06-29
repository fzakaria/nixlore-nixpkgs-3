From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Require 2FA for all committers
Date: Fri, 29 Jun 2018 10:15:09 +0000
Message-ID: <42761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42761
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gentoo GitHub organization was hacked due to a password being leaked. We will be requiring 2FA on ***July 6***. If your account does not have 2FA configured by that time, you will no longer have the ability to merge pull requests or push to the NixOS organization.

Once you have enabled 2FA please check the box next to your account.

If you miss the ***July 6*** deadline, we can reinstate your access after you enable 2FA -- contact us.

#### Reference documentation:

 - https://help.github.com/articles/securing-your-account-with-two-factor-authentication-2fa/
 - https://help.github.com/articles/requiring-two-factor-authentication-in-your-organization/

#### Applications:

 - Google Authenticator
 - Authy
 - Duo Security
 - FreeOTP+ on F-Droid
 - pass-otp
 - gopass

##### Hardware

If you have a FIDO / U2F token, you can use it with GitHub:

```
  hardware.u2f.enable = true;
```

and either use Google Chrome, or firefox-devedition-bin (firefox stable doesn't yet support u2f totally.) If you use firefox, visit `about:config`, search for `security.webauth.u2f`, and toggle it to `true` for it to work.

#### Accounts to go

- [ ] @antono
- [ ] @astsmtl
- [ ] @bluescreen303
- [x] @c0bw3b
- [ ] @civodul
- [ ] @cstrahan
- [ ] @edwtjo
- [ ] @errge
- [ ] @gridaphobe
- [ ] @lethalman
- [x] @maggesi
- [ ] @mornfall
- [x] @MP2E
- [x] @obadz
- [x] @Phreedom
- [ ] @qknight

### Completed

- [x] @7c6f434c
- [x] @AndersonTorres
- [x] @armijnhemel
- [x] @aszlig
- [x] @bendlas
- [x] @bennofs
- [x] @chaoflow
- [x] @cpages
- [x] @dezgeg
- [x] @dtzWill
- [x] @falsifian
- [x] @FRidh
- [x] @gebner
- [x] @GrahamcOfBorg
- [x] @matejc
- [x] @matthewbauer
- [x] @nckx
- [x] @nlewo
- [x] @ocharles
- [x] @peterhoeg
- [x] @peti
- [x] @rickynils
- [x] @svanderburg
- [x] @ts468
- [x] @viric
- [x] @vrthra
- [x] @amiddelk
- [x] @aristidb
- [x] @bjornfor
- [x] @pikajude
- [x] @rushmorem
- [x] @ttuegel
- [x] @vbgl

### Accounts to remove
- @DamienCassou: not maintaining nixpkgs anymore
- @amiddelk: not maintaining nixpkgs anymore

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42761
