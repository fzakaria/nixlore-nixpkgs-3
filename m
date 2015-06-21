From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: contributing guide: Commit message name not clear
Date: Sun, 21 Jun 2015 12:11:18 +0000
Message-ID: <8444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8444
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `CONTRIBUTING.md` states:

> - Format the commit in a following way:
> 
> ```
> (pkg-name | service-name): (update from -> to | init at version | refactor | etc)
> 
> Additional information.
> ```

but also:

> - Examples:
>   - foo-pkg: init at 2.0.1
>   - bar-pkg: update 3.0 -> 3.1.1
>   - lala-service: add bazBaz option
>   - tata-service: refactor config generation

So I'm not sure whether I should name my commit now

```
systemd: init at 123
```

or 

```
systemd-pkg: init at 123
```

Can someone clearify this please?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8444
