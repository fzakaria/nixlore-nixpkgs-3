From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kdenlive: motion tracking does not work
Date: Wed, 16 Dec 2026 10:03:44 +0000
Message-ID: <603129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603129
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Link to the initial Mastodon post about the issue: https://mastodon.social/@unfa/117792424427052020

Copy of the issue:
```
So in Kdenlive on NixOS motion tracking does NOT work in the distro-supplied version - it will waste your time processing, but will ultimately discard any work done.

However It DOES work in the official AppImage run via appimage-run and it does generate keyframes!

My public NixOS config is now updated to exclude Kdenlive for this single reason. I don't know how to "automate" pulling the AppImage and running that, so you'll have to do this on your own.

Sorry!
```
### Steps to reproduce

Run Kdenlive motion tracking things

### Minimal reproducer
```nix

```
### Expected behaviour

It should do the motion tracker without failing, just like the appimage version.

### Screenshots

https://github.com/user-attachments/assets/92d753f4-684f-459f-9a19-c7aceb383a1c

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

I don't have any of them, I am just adding a report on the behalf of @unfa.
Hopefully they will see this and comment.

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603129
