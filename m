From: "ModestTG" <ModestTG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: teamspeak6-client
Date: Mon, 14 Dec 2026 18:04:34 +0000
Message-ID: <602417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602417
X-GitHub-Login: ModestTG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix build --impure github:nixos/nixpkgs/a349d4b3ce421fa2a68b233bf13609665ebf0884#teamspeak6-client

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
teamspeak-client.tar.xz> trying https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta5.2/teamspeak-client.tar.xz
teamspeak-client.tar.xz>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
teamspeak-client.tar.xz>                                  Dload  Upload  Total   Spent   Left   Speed
teamspeak-client.tar.xz> 
teamspeak-client.tar.xz>   0      0   0      0   0      0      0      0                              0
teamspeak-client.tar.xz> curl: (22) The requested URL returned error: 404
teamspeak-client.tar.xz> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
teamspeak-client.tar.xz> 
teamspeak-client.tar.xz>   0      0   0      0   0      0      0      0                              0
teamspeak-client.tar.xz> curl: (22) The requested URL returned error: 404
teamspeak-client.tar.xz> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
teamspeak-client.tar.xz> 
teamspeak-client.tar.xz>   0      0   0      0   0      0      0      0                              0
teamspeak-client.tar.xz> curl: (22) The requested URL returned error: 404
teamspeak-client.tar.xz> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
teamspeak-client.tar.xz> 
teamspeak-client.tar.xz>   0      0   0      0   0      0      0      0                              0
teamspeak-client.tar.xz> curl: (22) The requested URL returned error: 404
teamspeak-client.tar.xz> error: cannot download teamspeak-client.tar.xz from any mirror
```

### Additional context

The source package doesn't seem to be available

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261206.f13cc22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.5) 2.35.6`
 - nixpkgs: `/nix/store/9r075ydffg4gvx5w32rl0hvprm56cq20-source`

### Notify maintainers

@drafolin @gepbird @jojosch 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602417
