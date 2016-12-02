From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Customization of idea.vmoptions
Date: Fri, 02 Dec 2016 21:51:01 +0000
Message-ID: <20870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20870
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Editing the [idea.vmoptions](https://www.jetbrains.com/help/idea/2016.3/tuning-intellij-idea.html#copy1) file is a pretty common thing to do with IntelliJ et al, to do things like increase the JVM's max heap size. It'd be  nice if we could add parameters to the JetBrains packages to let you build a customized derivation specifying what goes into vmoptions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20870
