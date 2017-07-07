From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4 nm-connection-editor's WPA2 wifi passwords do not persist through reboots
Date: Fri, 07 Jul 2017 13:57:00 +0000
Message-ID: <27208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27208
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
XFCE 4.12 won't remember WPA2 Personal password through reboots, unlike Plasma5, even though the password is saved via some dialog.

This makes XFCE4 on NixOS unattractive to use, because the password needs to be typed in every time the machine is booted.

### Steps to reproduce

1.  Start `nm-connnection-editor` in an XFCE4 session on a terminal
2. Set the correct password (if you type a password which conforms the right grammar you will see a message printed on the terminal (`** Message: Connection validates and can be saved
`))
3. Press the Save button.
4. Reboot
5. Login to XFCE 4 again.

## Technical details
17.03.1482.1b57bf274a (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27208
