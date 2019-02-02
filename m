From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 13:59:22 +0000
Message-ID: <54585.c459967234@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459967234
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcWeber

env_vars
```
declare -x AR="ar"
declare -x AS="as"
declare -x CC="gcc"
declare -x CONFIG_SHELL="/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash"
declare -x CXX="g++"
declare -x HOME="/homeless-shelter"
declare -x HOST_PATH="/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin:/nix/store/5c2428hk25dwsgnifcmn5dvgrwvvgvrx-findutils-4.6.0/bin:/nix/store/xfhxxapsygwz6k74nkikc1sp6yga6z59-diffutils-3.7/bin:/nix/store/4lvbww6zrphadhcbqidx8qskc0rsblg6-gnused-4.7/bin:/nix/store/f7c1ijdv5czqb0dxi4mi5wkfvi1pc7rn-gnugrep-3.3/bin:/nix/store/9jjxqhwak78zi94m7gvwdw3gqzd1hr1b-gawk-4.2.1/bin:/nix/store/6y95ihqqw5ws23mp74f919d5q49jin9l-gnutar-1.30/bin:/nix/store/i4m1hzhb1axvliw6qbn9mllj4dqb46kg-gzip-1.10/bin:/nix/store/jq5xf3914l56w1dlsdlsza76b782sdkj-bzip2-1.0.6.0.1-bin/bin:/nix/store/nj0aq4p4m55ci500x1flh8v2cc6snwh7-gnumake-4.2.1/bin:/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin:/nix/store/fbhgrqka1ld7n3njahrgpsi1rajpif69-patch-2.7.6/bin:/nix/store/q54svsx75b23y8n5l55zvj2cmcihgrdk-xz-5.2.4-bin/bin"
declare -x LD="ld"
declare -x NIX_BINTOOLS="/nix/store/lwdkm354f3zzsvkf7pqmnc8w6r164b42-binutils-wrapper-2.30"
declare -x NIX_BINTOOLS_WRAPPER_x86_64_unknown_linux_gnu_TARGET_HOST="1"
declare -x NIX_BUILD_CORES="16"
declare -x NIX_BUILD_TOP="/build"
declare -x NIX_CC="/nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0"
declare -x NIX_CC_WRAPPER_x86_64_unknown_linux_gnu_TARGET_HOST="1"
declare -x NIX_ENFORCE_NO_NATIVE="1"
declare -x NIX_ENFORCE_PURITY="1"
declare -x NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"
declare -x NIX_INDENT_MAKE="1"
declare -x NIX_LDFLAGS="-rpath /nix/store/nd4q43icw42skl4j4lpcx84wql1jcsga-neovim-0.3.4/lib64 -rpath /nix/store/nd4q43icw42skl4j4lpcx84wql1jcsga-neovim-0.3.4/lib "
declare -x NIX_LOG_FD="2"
declare -x NIX_STORE="/nix/store"
declare -x NM="nm"
declare -x OBJCOPY="objcopy"
declare -x OBJDUMP="objdump"
declare -x OLDPWD
declare -x PATH="/nix/store/j4x44bjjgwy7hm7lazj8xnr9mnlfiksh-patchelf-0.9/bin:/nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin:/nix/store/4ga86h16l157r7bas9hcwxgl9d3r32s6-gcc-7.4.0/bin:/nix/store/rjsymbdxlwmfbpasn0jik1w97wgfk3qj-glibc-2.27-bin/bin:/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin:/nix/store/lwdkm354f3zzsvkf7pqmnc8w6r164b42-binutils-wrapper-2.30/bin:/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin:/nix/store/rjsymbdxlwmfbpasn0jik1w97wgfk3qj-glibc-2.27-bin/bin:/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin:/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin:/nix/store/5c2428hk25dwsgnifcmn5dvgrwvvgvrx-findutils-4.6.0/bin:/nix/store/xfhxxapsygwz6k74nkikc1sp6yga6z59-diffutils-3.7/bin:/nix/store/4lvbww6zrphadhcbqidx8qskc0rsblg6-gnused-4.7/bin:/nix/store/f7c1ijdv5czqb0dxi4mi5wkfvi1pc7rn-gnugrep-3.3/bin:/nix/store/9jjxqhwak78zi94m7gvwdw3gqzd1hr1b-gawk-4.2.1/bin:/nix/store/6y95ihqqw5ws23mp74f919d5q49jin9l-gnutar-1.30/bin:/nix/store/i4m1hzhb1axvliw6qbn9mllj4dqb46kg-gzip-1.10/bin:/nix/store/jq5xf3914l56w1dlsdlsza76b782sdkj-bzip2-1.0.6.0.1-bin/bin:/nix/store/nj0aq4p4m55ci500x1flh8v2cc6snwh7-gnumake-4.2.1/bin:/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin:/nix/store/fbhgrqka1ld7n3njahrgpsi1rajpif69-patch-2.7.6/bin:/nix/store/q54svsx75b23y8n5l55zvj2cmcihgrdk-xz-5.2.4-bin/bin"
declare -x PWD="/build"
declare -x RANLIB="ranlib"
declare -x READELF="readelf"
declare -x SHELL="/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash"
declare -x SHLVL="1"
declare -x SIZE="size"
declare -x SOURCE_DATE_EPOCH="1"
declare -x SSL_CERT_FILE="/no-cert-file.crt"
declare -x STRINGS="strings"
declare -x STRIP="strip"
declare -x TEMP="/build"
declare -x TEMPDIR="/build"
declare -x TMP="/build"
declare -x TMPDIR="/build"
declare -x TZ="UTC"
declare -x _PATH="/nix/store/j4x44bjjgwy7hm7lazj8xnr9mnlfiksh-patchelf-0.9/bin:/nix/store/isg8rxaxkijl9x3hr2gzsf8pqfnqxg3k-gcc-wrapper-7.4.0/bin:/nix/store/4ga86h16l157r7bas9hcwxgl9d3r32s6-gcc-7.4.0/bin:/nix/store/rjsymbdxlwmfbpasn0jik1w97wgfk3qj-glibc-2.27-bin/bin:/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin:/nix/store/lwdkm354f3zzsvkf7pqmnc8w6r164b42-binutils-wrapper-2.30/bin:/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin:/nix/store/rjsymbdxlwmfbpasn0jik1w97wgfk3qj-glibc-2.27-bin/bin:/nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin"
declare -x buildCommand="if [ ! -x \"/nix/store/qfac63crw2dcfsv25fk39q9n08cxzw3y-neovim-unwrapped-0.3.4/bin/nvim\" ]
then
    echo \"cannot find executable file \\\`/nix/store/qfac63crw2dcfsv25fk39q9n08cxzw3y-neovim-unwrapped-0.3.4/bin/nvim'\"
    exit 1
fi

makeWrapper \"\$(readlink -v --canonicalize-existing \"/nix/store/qfac63crw2dcfsv25fk39q9n08cxzw3y-neovim-unwrapped-0.3.4/bin/nvim\")\" \\
  \"\$out/bin/nvim\" --add-flags \" \\
--cmd \\\"let g:loaded_node_provider=1\\\" \\
--cmd \\\"let g:python_host_prog='\$out/bin/nvim-python'\\\" \\
--cmd \\\"let g:python3_host_prog='\$out/bin/nvim-python3'\\\" \\
--cmd \\\"let g:ruby_host_prog='\$out/bin/nvim-ruby'\\\" \" \\
--suffix PATH : /nix/store/r1y3jnzsl1ywmfv5js9ba8wif8zw5q4x-neovim-ruby-env/bin \\
--set GEM_HOME /nix/store/r1y3jnzsl1ywmfv5js9ba8wif8zw5q4x-neovim-ruby-env/lib/ruby/gems/2.5.0
# copy and patch the original neovim.desktop file
mkdir -p \$out/share/applications
substitute /nix/store/qfac63crw2dcfsv25fk39q9n08cxzw3y-neovim-unwrapped-0.3.4/share/applications/nvim.desktop \$out/share/applications/nvim.desktop \\
  --replace 'TryExec=nvim' \"TryExec=\$out/bin/nvim\" \\
  --replace 'Name=Neovim' 'Name=WrappedNeovim'
makeWrapper /nix/store/7bds2hh4majqz8x90izvbx79czdq6gs6-python-2.7.15-env/bin/python \$out/bin/nvim-python --unset PYTHONPATH
makeWrapper /nix/store/dg3bkgkhmk2bgn8mb13xjn0i7k9sr7v9-python3-3.7.2-env/bin/python3 \$out/bin/nvim-python3 --unset PYTHONPATH
ln -s /nix/store/r1y3jnzsl1ywmfv5js9ba8wif8zw5q4x-neovim-ruby-env/bin/neovim-ruby-host \$out/bin/nvim-ruby
ln -s \$out/bin/nvim \$out/bin/vim
echo \"Generating remote plugin manifest\"
export NVIM_RPLUGIN_MANIFEST=\$out/rplugin.vim
# Launch neovim with a vimrc file containing only the generated plugin
# code. Pass various flags to disable temp file generation
# (swap/viminfo) and redirect errors to stderr.
# Only display the log on error since it will contain a few normally
# irrelevant messages.
if ! \$out/bin/nvim \\
  -u /nix/store/phrvqh8r3hxr2rys95xfb36v6cyv3gbg-vimrc \\
  -i NONE -n \\
  -E -V1rplugins.log -s \\
  +UpdateRemotePlugins +quit! > outfile 2>&1; then
  cat outfile
  echo -e \"\\nGenerating rplugin.vim failed!\"
  exit 1
fi
unset NVIM_RPLUGIN_MANIFEST

# this relies on a patched neovim, see
# https://github.com/neovim/neovim/issues/9413
wrapProgram \$out/bin/nvim \\
  --set NVIM_SYSTEM_RPLUGIN_MANIFEST \$out/rplugin.vim \\
  --add-flags \"-u /nix/store/jf6m2w0fqca4119h4klwv56sbayyzi73-vimrc\"
"
declare -x buildInputs="/nix/store/25ri300myxzi2lqyxs2y2ciwb0q0gl4g-hook"
declare -x builder="/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash"
declare -x configureFlags=""
declare -x depsBuildBuild=""
declare -x depsBuildBuildPropagated=""
declare -x depsBuildTarget=""
declare -x depsBuildTargetPropagated=""
declare -x depsHostHost=""
declare -x depsHostHostPropagated=""
declare -x depsTargetTarget=""
declare -x depsTargetTargetPropagated=""
declare -x doCheck=""
declare -x doInstallCheck=""
declare -x name="neovim-0.3.4"
declare -x nativeBuildInputs=""
declare -x out="/nix/store/nd4q43icw42skl4j4lpcx84wql1jcsga-neovim-0.3.4"
declare -x outputs="out"
declare -x preferLocalBuild="1"
declare -x propagatedBuildInputs=""
declare -x propagatedNativeBuildInputs=""
declare -x shell="/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash"
declare -x stdenv="/nix/store/yax21ms90cwr2l4rygd60wfbpfwg5hip-stdenv-linux"
declare -x strictDeps=""
declare -x system="x86_64-linux"
```
/nix/store/jf6m2w0fqca4119h4klwv56sbayyzi73-vimrc
```
" minimal setup, generated by NIX
set nocompatible

let g:nix_plugin_locations = {}
let g:nix_plugin_locations['ctrlp'] = "/nix/store/q5ixw86ij2fdc0mz73sazy8q09qdil86-vimplugin-ctrlp-vim-2018-11-22/share/vim-plugins/ctrlp-vim"
let g:nix_plugin_locations['rust-vim'] = "/nix/store/v0idm4bqzprlqaxd2f83pgq9izjp5wyk-vimplugin-rust-vim-2019-01-01/share/vim-plugins/rust-vim"
let g:nix_plugin_locations['solarized8'] = "/nix/store/lz6pg4b37zwln2j1ig3f2135w5y2vsg3-vimplugin-vim-solarized8/share/vim-plugins/vim-solarized8"
let g:nix_plugin_locations['matchmaker'] = "/nix/store/kyggxl530673faf0anpr5nbl117sdp17-vimplugin-vim-matchmaker/share/vim-plugins/vim-matchmaker"
let g:nix_plugin_locations['vim-addon-nix'] = "/nix/store/23ayk1bkvix3xscmfd3samb9avyhh44p-vimplugin-vim-addon-nix-2017-09-11/share/vim-plugins/vim-addon-nix"
let g:nix_plugin_locations['vim-addon-completion'] = "/nix/store/8dy2nbv10gl8cs8jgfjn70w6xlpiim7n-vimplugin-vim-addon-completion-2015-02-10/share/vim-plugins/vim-addon-completion"
let g:nix_plugin_locations['vim-addon-goto-thing-at-cursor'] = "/nix/store/2zrfbi47hwda5j6i383w46hk1cb7yn4r-vimplugin-vim-addon-goto-thing-at-cursor-2018-12-28/share/vim-plugins/vim-addon-goto-thing-at-cursor"
let g:nix_plugin_locations['vim-addon-errorformats'] = "/nix/store/izg2nicphs04x0fpvdal7apk9vi4ly9v-vimplugin-vim-addon-errorformats-2014-11-05/share/vim-plugins/vim-addon-errorformats"
let g:nix_plugin_locations['vim-addon-actions'] = "/nix/store/bj1yqaw3cmq00jf7b185mk5y32kgmghm-vimplugin-vim-addon-actions-2018-01-18/share/vim-plugins/vim-addon-actions"
let g:nix_plugin_locations['vim-addon-mw-utils'] = "/nix/store/gaa8cixzx384vmsc5wwxhca43hxzk25r-vimplugin-vim-addon-mw-utils-2018-03-09/share/vim-plugins/vim-addon-mw-utils"
let g:nix_plugin_locations['tlib_vim'] = "/nix/store/isy9rjwhhiymz94fvy1saj86i91sq08d-vimplugin-tlib_vim-2018-04-08/share/vim-plugins/tlib_vim"

let g:nix_plugin_locations['vim-addon-manager'] = "/nix/store/pdm01a3vvzqnnfkfp3kqnraxw8lzw3ql-vimplugin-vim-addon-manager-2018-07-27/share/vim-plugins/vim-addon-manager"

let g:vim_addon_manager = {}

if exists('g:nix_plugin_locations')
  " nix managed config

  " override default function making VAM aware of plugin locations:
  fun! NixPluginLocation(name)
    let path = get(g:nix_plugin_locations, a:name, "")
    return path == "" ? vam#DefaultPluginDirFromName(a:name) : path
  endfun
  let g:vim_addon_manager.plugin_dir_by_name = 'NixPluginLocation'
  " tell Vim about VAM:
  let &rtp.=(empty(&rtp)?"":','). g:nix_plugin_locations['vim-addon-manager']
else
  " standalone config

  let &rtp.=(empty(&rtp)?"":',').c.plugin_root_dir.'/vim-addon-manager'
  if !isdirectory(c.plugin_root_dir.'/vim-addon-manager/autoload')
    " checkout VAM
    execute '!git clone --depth=1 https://github.com/MarcWeber/vim-addon-manager '
        \       shellescape(c.plugin_root_dir.'/vim-addon-manager', 1)
  endif
endif

" tell vam about which plugins to load when:
let l = []
call add(l, {'name': 'ctrlp'})
call add(l, {'name': 'rust-vim'})
call add(l, {'name': 'solarized8'})
call add(l, {'name': 'matchmaker'})
call add(l, {'name': 'vim-addon-nix'})

call vam#Scripts(l, {})







filetype indent plugin on | syn on
```
