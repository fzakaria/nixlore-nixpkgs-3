From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: akonadi_folderarchive_agent is not found in kdepim
Date: Fri, 10 Oct 2014 08:30:41 +0000
Message-ID: <4451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4451
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/share/akonadi/agents/folderarchiveagent.desktop exists and points to akonadi_folderarchive_agent
Because akonadi_folderarchive_agent cannot be found, kmail will block the ui with a message that says that akonadi is not optional. The details dialog says 'no resource agents found' and the $HOME/.local/share/akonadi/akonadi_control.error says 'Executable "akonadi_folderarchive_agent" for agent "akonadi_folderarchive_agent" could not be found!'.

This is an issue for current master (kde 4.14.1).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4451
