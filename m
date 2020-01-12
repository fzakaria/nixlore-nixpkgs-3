From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Nixpkgs manual structure: visibility of package usage notes
Date: Sun, 12 Jan 2020 13:21:19 +0000
Message-ID: <77555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77555
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently package usage information such as OpenGL use on non-NixOS is inside «Builders» section.

**Additional context**

Some parts of Nixpkgs manual are intended for package users, and some for package developers. Right now the parts for package users are inside the section «Builders» even though they provide no information about any kind of builders.

Previously I tried to separate package-specific development notes and package-specific use notes in #60682 and move the use notes higher (as they are more likely to be useful to the first-time manual reader) but apparently the result was not self-evident enough as shown by #71434

Still, I believe that putting subsections on locales or OpenGL or Nginx ETags inside Builders → Packages does not match the top-level header, hurts discoverability and makes the manual less useful.

As I have previously failed to find a good structure for all that, I ask what are the better alternatives.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77555
