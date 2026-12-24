From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 5.5.7 -> 5.5.8
Date: Thu, 24 Dec 2026 21:23:57 +0000
Message-ID: <606104.r6501198827@nixpkgs.nixlore.dev>
In-Reply-To: <606104@nixpkgs.nixlore.dev>
References: <606104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606104#pullrequestreview-6501198827
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /nix/store/djbb50kvlnn5hyjkmnaz0lpl18y6xw4i-sauce-connect-5.5.8/bin/sc
Sauce Connect Proxy opens a secure tunnel between Sauce Labs and apps
hosted on your local network or behind a firewall.

Usage:
  sc <command> [options]

Commands:
  run           Start a tunnel
  legacy        Start a tunnel in Sauce Connect 4.9 compatibility mode
  version       Show version information
  completion    Generate a shell autocompletion script

Global options:
    -c, --config-file <path> (env SAUCE_CONFIG_FILE)
	Load options from a config file. Formats: YAML (default), JSON, TOML, HCL, Java properties.

    -h, --help
	help for sc

Examples:
  sc run --username <user> --access-key <key> --region us-west --tunnel-name <tunnel name>
  sc run --config-file sauce-connect.yaml

Run sc <command> --help to see all options for a command.
Docs: https://docs.saucelabs.com/secure-connections/sauce-connect-5/
```
