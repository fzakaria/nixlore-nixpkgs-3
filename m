From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modules: How to specify an option is not optional?
Date: Mon, 29 Feb 2016 00:44:23 +0000
Message-ID: <13560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13560
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to create a module for the [isso](https://posativ.org/isso) discussion system.

When the user enables it, he has to set the config via a `config` option, otherwise isso won’t do anything sensible.

The way I do it now is not set any default and simply use it when enabled, so the module system throws the following error:

```
error: The option `services.isso.config' is used but not defined.
(use ‘--show-trace’ to show detailed location information)
```

I think that could be a bit misleading maybe, is it supposed to be done this way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13560
