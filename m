From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curated package collections, called "channels"
Date: Sun, 17 Feb 2019 01:34:49 +0000
Message-ID: <55924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55924
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature/Enhancement

### Basis

I want to install a set of items that are commonly installed on KDE desktop environments, such as a calculator, text editor, and more. Typically, the user agrees to this set of software when they choose their distribution. In a sense, distributions are just curated collections of software. This should actually be done on top of a base system (NixOS/Archlinux/etc), and users should not need to change distros just to get a system that is optimized for Digital Audio production or Video production or Office Workstation use or a Server environment.

### Idea

Software packages that make sense together should be offered in curated "streams" or "channels". Yes, I know "channels" currently means something different. The current concept of software channels should be renamed to "software sources" (aka "repositories").

#### Isn't this the same as a meta-package? Why or why not?
The current meaning of "meta-packages" is similar to what the new "channels" means. "Channels" borrows the nomenclature from popular software and services like music websites and video websites that users are familiar with. Similar to those services, when you tune into these software channels, you will be subject to the curator's choices about what is appropriate and what makes sense together. This requires a distinction between basic meta-packages and the new idea of channels. The software in a basic meta-package is whatever is dictated by the project's developers and what they choose to release as a complete project. On the other hand, channels contain packages that depend on each other for an overall subjective experience for the end-user.

#### Browsing channels
Channels should be listed and browsed separately from the basic packages. These are completely different things with different purposes. Do not mix them together.

#### Why is this NixOS's problem and not KDE's or GNOME's?
In a sense, these "channels" should be a feature within the Desktop Environment itself, but it has to be implemented at the level of the package manager, so the KDE/GNOME developers will never be able to implement this themselves.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55924
