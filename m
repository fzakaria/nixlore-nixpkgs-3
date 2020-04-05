From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Sun, 05 Apr 2020 12:04:01 +0000
Message-ID: <84189.c609405455@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-609405455
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae you're okay with me adding this to the PR:

```patch
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f0a00b4e39e..667819252db 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3184,6 +3184,12 @@
     githubId = 4085046;
     name = "Imuli";
   };
+  immae = {
+    email = REDACTED;
+    github = "immae";
+    githubId = 510202;
+    name = "Immae";
+  };
   infinisil = {
     email = REDACTED;
     github = "infinisil";
```

(I redacted the mails to not leak stuff here)
