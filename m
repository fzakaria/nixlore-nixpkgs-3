From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Let systemd units define their documentation
Date: Mon, 20 Oct 2014 11:35:03 +0000
Message-ID: <4601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4601
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd units can define their documentation through the `Documentation`
option. From `man:systemd.unit(5)`:

```
  Documentation=
   A space-separated list of URIs referencing documentation for this unit
   or its configuration. Accepted are only URIs of the types "http://",
   "https://", "file:", "info:", "man:". For more information about the
   syntax of these URIs, see uri(7). The URIs should be listed in order
   of relevance, starting with the most relevant. It is a good idea to
   first reference documentation that explains what the unit's purpose
   is, followed by how it is configured, followed by any other related
   documentation. This option may be specified more than once, in which
   case the specified list of URIs is merged. If the empty string is
   assigned to this option, the list is reset and all prior assignments
   will have no effect.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4601
base-commit: 594f354bc763874647174c16c55f4f26e3aa7fe0
